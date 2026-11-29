import SceneKit
import UIKit

/// Soft HT SoftPasturePanelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasturePanelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHADBlooms(on: root)
        addHADStems(on: root)
        addHADLeaves(on: root)
        addHADBees(on: root)
        addHADDew(on: root)
        addHADGrass(on: root)
        addHADButterfly(on: root)
        addHADStone(on: root)
        addHADSoil(on: root)
        addHADCloth(on: root)
        addHADBase(on: root)
        addHADShadow(on: root)
        polishSoftPasturePanelBarnMossCrestMaterials(on: root)
    }

    private static func addHADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasturePanelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHADStems(on root: SCNNode) {
        if root.childNode(withName: "htHADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasturePanelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasturePanelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHADBees(on root: SCNNode) {
        if root.childNode(withName: "htHADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasturePanelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHADDew(on root: SCNNode) {
        if root.childNode(withName: "htHADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasturePanelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHADGrass(on root: SCNNode) {
        if root.childNode(withName: "htHADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasturePanelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasturePanelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHADStone(on root: SCNNode) {
        if root.childNode(withName: "htHADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasturePanelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHADSoil(on root: SCNNode) {
        if root.childNode(withName: "htHADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPasturePanelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHADCloth(on root: SCNNode) {
        if root.childNode(withName: "htHADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPasturePanelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHADBase(on root: SCNNode) {
        if root.childNode(withName: "htHADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPasturePanelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHADShadow(on root: SCNNode) {
        if root.childNode(withName: "htHADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHADShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPasturePanelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasturePanelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
