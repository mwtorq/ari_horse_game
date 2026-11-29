import SceneKit
import UIKit

/// Soft HT SoftKevlarBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKevlarBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCEBlooms(on: root)
        addFCEStems(on: root)
        addFCELeaves(on: root)
        addFCEBees(on: root)
        addFCEDew(on: root)
        addFCEGrass(on: root)
        addFCEButterfly(on: root)
        addFCEStone(on: root)
        addFCESoil(on: root)
        addFCECloth(on: root)
        addFCEBase(on: root)
        addFCEShadow(on: root)
        polishSoftKevlarBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKevlarBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCEStems(on root: SCNNode) {
        if root.childNode(withName: "htFCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKevlarBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKevlarBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCEBees(on root: SCNNode) {
        if root.childNode(withName: "htFCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKevlarBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCEDew(on root: SCNNode) {
        if root.childNode(withName: "htFCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKevlarBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKevlarBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKevlarBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCEStone(on root: SCNNode) {
        if root.childNode(withName: "htFCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKevlarBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCESoil(on root: SCNNode) {
        if root.childNode(withName: "htFCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKevlarBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCECloth(on root: SCNNode) {
        if root.childNode(withName: "htFCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKevlarBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCEBase(on root: SCNNode) {
        if root.childNode(withName: "htFCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKevlarBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKevlarBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKevlarBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
