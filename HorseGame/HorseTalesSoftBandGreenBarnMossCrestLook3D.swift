import SceneKit
import UIKit

/// Soft HT SoftBandGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMFBlooms(on: root)
        addKMFStems(on: root)
        addKMFLeaves(on: root)
        addKMFBees(on: root)
        addKMFDew(on: root)
        addKMFGrass(on: root)
        addKMFButterfly(on: root)
        addKMFStone(on: root)
        addKMFSoil(on: root)
        addKMFCloth(on: root)
        addKMFBase(on: root)
        addKMFShadow(on: root)
        polishSoftBandGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMFStems(on root: SCNNode) {
        if root.childNode(withName: "htKMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMFBees(on root: SCNNode) {
        if root.childNode(withName: "htKMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMFDew(on root: SCNNode) {
        if root.childNode(withName: "htKMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMFStone(on root: SCNNode) {
        if root.childNode(withName: "htKMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMFBase(on root: SCNNode) {
        if root.childNode(withName: "htKMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
