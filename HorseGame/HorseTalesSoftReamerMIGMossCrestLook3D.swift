import SceneKit
import UIKit

/// Soft HT SoftReamerMIGMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReamerMIGMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKFBlooms(on: root)
        addEKFStems(on: root)
        addEKFLeaves(on: root)
        addEKFBees(on: root)
        addEKFDew(on: root)
        addEKFGrass(on: root)
        addEKFButterfly(on: root)
        addEKFStone(on: root)
        addEKFSoil(on: root)
        addEKFCloth(on: root)
        addEKFBase(on: root)
        addEKFShadow(on: root)
        polishSoftReamerMIGMossCrestMaterials(on: root)
    }

    private static func addEKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReamerMIGMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKFStems(on root: SCNNode) {
        if root.childNode(withName: "htEKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReamerMIGMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReamerMIGMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKFBees(on root: SCNNode) {
        if root.childNode(withName: "htEKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReamerMIGMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKFDew(on root: SCNNode) {
        if root.childNode(withName: "htEKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReamerMIGMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReamerMIGMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReamerMIGMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKFStone(on root: SCNNode) {
        if root.childNode(withName: "htEKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReamerMIGMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReamerMIGMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReamerMIGMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKFBase(on root: SCNNode) {
        if root.childNode(withName: "htEKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReamerMIGMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReamerMIGMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReamerMIGMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
