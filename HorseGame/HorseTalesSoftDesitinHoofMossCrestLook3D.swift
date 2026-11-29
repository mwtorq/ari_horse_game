import SceneKit
import UIKit

/// Soft HT SoftDesitinHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesitinHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDLBlooms(on: root)
        addFDLStems(on: root)
        addFDLLeaves(on: root)
        addFDLBees(on: root)
        addFDLDew(on: root)
        addFDLGrass(on: root)
        addFDLButterfly(on: root)
        addFDLStone(on: root)
        addFDLSoil(on: root)
        addFDLCloth(on: root)
        addFDLBase(on: root)
        addFDLShadow(on: root)
        polishSoftDesitinHoofMossCrestMaterials(on: root)
    }

    private static func addFDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesitinHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDLStems(on root: SCNNode) {
        if root.childNode(withName: "htFDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesitinHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesitinHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDLBees(on root: SCNNode) {
        if root.childNode(withName: "htFDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesitinHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDLDew(on root: SCNNode) {
        if root.childNode(withName: "htFDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesitinHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesitinHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesitinHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDLStone(on root: SCNNode) {
        if root.childNode(withName: "htFDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesitinHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDesitinHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDesitinHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDLBase(on root: SCNNode) {
        if root.childNode(withName: "htFDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDesitinHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDesitinHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesitinHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
