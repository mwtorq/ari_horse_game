import SceneKit
import UIKit

/// Soft HT SoftBuckleSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPDBlooms(on: root)
        addKPDStems(on: root)
        addKPDLeaves(on: root)
        addKPDBees(on: root)
        addKPDDew(on: root)
        addKPDGrass(on: root)
        addKPDButterfly(on: root)
        addKPDStone(on: root)
        addKPDSoil(on: root)
        addKPDCloth(on: root)
        addKPDBase(on: root)
        addKPDShadow(on: root)
        polishSoftBuckleSignBarnMossCrestMaterials(on: root)
    }

    private static func addKPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPDStems(on root: SCNNode) {
        if root.childNode(withName: "htKPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPDBees(on root: SCNNode) {
        if root.childNode(withName: "htKPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPDDew(on root: SCNNode) {
        if root.childNode(withName: "htKPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPDStone(on root: SCNNode) {
        if root.childNode(withName: "htKPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPDBase(on root: SCNNode) {
        if root.childNode(withName: "htKPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
