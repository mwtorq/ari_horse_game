import SceneKit
import UIKit

/// Soft HT SoftSawWhetBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSawWhetBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSFBlooms(on: root)
        addDSFStems(on: root)
        addDSFLeaves(on: root)
        addDSFBees(on: root)
        addDSFDew(on: root)
        addDSFGrass(on: root)
        addDSFButterfly(on: root)
        addDSFStone(on: root)
        addDSFSoil(on: root)
        addDSFCloth(on: root)
        addDSFBase(on: root)
        addDSFShadow(on: root)
        polishSoftSawWhetBoxMossCrestMaterials(on: root)
    }

    private static func addDSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSawWhetBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSFStems(on root: SCNNode) {
        if root.childNode(withName: "htDSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSawWhetBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSawWhetBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSFBees(on root: SCNNode) {
        if root.childNode(withName: "htDSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSawWhetBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSFDew(on root: SCNNode) {
        if root.childNode(withName: "htDSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSawWhetBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSawWhetBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSawWhetBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSFStone(on root: SCNNode) {
        if root.childNode(withName: "htDSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSawWhetBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSawWhetBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSawWhetBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSFBase(on root: SCNNode) {
        if root.childNode(withName: "htDSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSawWhetBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSawWhetBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSawWhetBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
