import SceneKit
import UIKit

/// Soft HT SoftSpurRightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurRightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICFBlooms(on: root)
        addICFStems(on: root)
        addICFLeaves(on: root)
        addICFBees(on: root)
        addICFDew(on: root)
        addICFGrass(on: root)
        addICFButterfly(on: root)
        addICFStone(on: root)
        addICFSoil(on: root)
        addICFCloth(on: root)
        addICFBase(on: root)
        addICFShadow(on: root)
        polishSoftSpurRightBarnMossCrestMaterials(on: root)
    }

    private static func addICFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurRightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICFStems(on root: SCNNode) {
        if root.childNode(withName: "htICFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurRightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurRightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICFBees(on root: SCNNode) {
        if root.childNode(withName: "htICFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurRightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICFDew(on root: SCNNode) {
        if root.childNode(withName: "htICFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurRightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICFGrass(on root: SCNNode) {
        if root.childNode(withName: "htICFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurRightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurRightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICFStone(on root: SCNNode) {
        if root.childNode(withName: "htICFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurRightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICFSoil(on root: SCNNode) {
        if root.childNode(withName: "htICFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurRightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICFCloth(on root: SCNNode) {
        if root.childNode(withName: "htICFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurRightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICFBase(on root: SCNNode) {
        if root.childNode(withName: "htICFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurRightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICFShadow(on root: SCNNode) {
        if root.childNode(withName: "htICFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurRightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurRightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
