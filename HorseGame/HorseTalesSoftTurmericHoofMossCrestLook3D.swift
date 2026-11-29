import SceneKit
import UIKit

/// Soft HT SoftTurmericHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurmericHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFESBlooms(on: root)
        addFESStems(on: root)
        addFESLeaves(on: root)
        addFESBees(on: root)
        addFESDew(on: root)
        addFESGrass(on: root)
        addFESButterfly(on: root)
        addFESStone(on: root)
        addFESSoil(on: root)
        addFESCloth(on: root)
        addFESBase(on: root)
        addFESShadow(on: root)
        polishSoftTurmericHoofMossCrestMaterials(on: root)
    }

    private static func addFESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurmericHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFESStems(on root: SCNNode) {
        if root.childNode(withName: "htFESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurmericHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurmericHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFESBees(on root: SCNNode) {
        if root.childNode(withName: "htFESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurmericHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFESDew(on root: SCNNode) {
        if root.childNode(withName: "htFESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurmericHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFESGrass(on root: SCNNode) {
        if root.childNode(withName: "htFESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurmericHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurmericHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFESStone(on root: SCNNode) {
        if root.childNode(withName: "htFESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurmericHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFESSoil(on root: SCNNode) {
        if root.childNode(withName: "htFESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTurmericHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFESCloth(on root: SCNNode) {
        if root.childNode(withName: "htFESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTurmericHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFESBase(on root: SCNNode) {
        if root.childNode(withName: "htFESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTurmericHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFESShadow(on root: SCNNode) {
        if root.childNode(withName: "htFESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFESShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTurmericHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurmericHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
