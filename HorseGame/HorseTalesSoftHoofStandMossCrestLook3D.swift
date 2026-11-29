import SceneKit
import UIKit

/// Soft HT SoftHoofStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASRBlooms(on: root)
        addASRStems(on: root)
        addASRLeaves(on: root)
        addASRBees(on: root)
        addASRDew(on: root)
        addASRGrass(on: root)
        addASRButterfly(on: root)
        addASRStone(on: root)
        addASRSoil(on: root)
        addASRCloth(on: root)
        addASRBase(on: root)
        addASRShadow(on: root)
        polishSoftHoofStandMossCrestMaterials(on: root)
    }

    private static func addASRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASRStems(on root: SCNNode) {
        if root.childNode(withName: "htASRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASRBees(on root: SCNNode) {
        if root.childNode(withName: "htASRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASRDew(on root: SCNNode) {
        if root.childNode(withName: "htASRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASRGrass(on root: SCNNode) {
        if root.childNode(withName: "htASRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASRStone(on root: SCNNode) {
        if root.childNode(withName: "htASRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASRSoil(on root: SCNNode) {
        if root.childNode(withName: "htASRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASRCloth(on root: SCNNode) {
        if root.childNode(withName: "htASRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASRBase(on root: SCNNode) {
        if root.childNode(withName: "htASRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASRShadow(on root: SCNNode) {
        if root.childNode(withName: "htASRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
