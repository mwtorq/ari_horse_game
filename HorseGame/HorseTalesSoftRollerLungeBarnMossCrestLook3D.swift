import SceneKit
import UIKit

/// Soft HT SoftRollerLungeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerLungeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLXBlooms(on: root)
        addFLXStems(on: root)
        addFLXLeaves(on: root)
        addFLXBees(on: root)
        addFLXDew(on: root)
        addFLXGrass(on: root)
        addFLXButterfly(on: root)
        addFLXStone(on: root)
        addFLXSoil(on: root)
        addFLXCloth(on: root)
        addFLXBase(on: root)
        addFLXShadow(on: root)
        polishSoftRollerLungeBarnMossCrestMaterials(on: root)
    }

    private static func addFLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerLungeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLXStems(on root: SCNNode) {
        if root.childNode(withName: "htFLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerLungeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerLungeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLXBees(on root: SCNNode) {
        if root.childNode(withName: "htFLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerLungeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLXDew(on root: SCNNode) {
        if root.childNode(withName: "htFLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerLungeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerLungeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerLungeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLXStone(on root: SCNNode) {
        if root.childNode(withName: "htFLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerLungeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollerLungeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollerLungeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLXBase(on root: SCNNode) {
        if root.childNode(withName: "htFLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollerLungeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollerLungeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerLungeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
