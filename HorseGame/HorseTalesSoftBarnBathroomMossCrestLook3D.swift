import SceneKit
import UIKit

/// Soft HT SoftBarnBathroomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBathroomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPDBlooms(on: root)
        addGPDStems(on: root)
        addGPDLeaves(on: root)
        addGPDBees(on: root)
        addGPDDew(on: root)
        addGPDGrass(on: root)
        addGPDButterfly(on: root)
        addGPDStone(on: root)
        addGPDSoil(on: root)
        addGPDCloth(on: root)
        addGPDBase(on: root)
        addGPDShadow(on: root)
        polishSoftBarnBathroomMossCrestMaterials(on: root)
    }

    private static func addGPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBathroomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPDStems(on root: SCNNode) {
        if root.childNode(withName: "htGPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBathroomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBathroomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPDBees(on root: SCNNode) {
        if root.childNode(withName: "htGPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBathroomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPDDew(on root: SCNNode) {
        if root.childNode(withName: "htGPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBathroomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBathroomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBathroomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPDStone(on root: SCNNode) {
        if root.childNode(withName: "htGPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBathroomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBathroomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBathroomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPDBase(on root: SCNNode) {
        if root.childNode(withName: "htGPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBathroomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBathroomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBathroomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
