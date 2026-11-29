import SceneKit
import UIKit

/// Soft HT SoftRubberMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUNBlooms(on: root)
        addAUNStems(on: root)
        addAUNLeaves(on: root)
        addAUNBees(on: root)
        addAUNDew(on: root)
        addAUNGrass(on: root)
        addAUNButterfly(on: root)
        addAUNStone(on: root)
        addAUNSoil(on: root)
        addAUNCloth(on: root)
        addAUNBase(on: root)
        addAUNShadow(on: root)
        polishSoftRubberMatMossCrestMaterials(on: root)
    }

    private static func addAUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUNStems(on root: SCNNode) {
        if root.childNode(withName: "htAUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUNBees(on root: SCNNode) {
        if root.childNode(withName: "htAUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUNDew(on root: SCNNode) {
        if root.childNode(withName: "htAUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUNStone(on root: SCNNode) {
        if root.childNode(withName: "htAUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUNBase(on root: SCNNode) {
        if root.childNode(withName: "htAUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
