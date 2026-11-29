import SceneKit
import UIKit

/// Soft HT SoftSweatBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCIBlooms(on: root)
        addFCIStems(on: root)
        addFCILeaves(on: root)
        addFCIBees(on: root)
        addFCIDew(on: root)
        addFCIGrass(on: root)
        addFCIButterfly(on: root)
        addFCIStone(on: root)
        addFCISoil(on: root)
        addFCICloth(on: root)
        addFCIBase(on: root)
        addFCIShadow(on: root)
        polishSoftSweatBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCIStems(on root: SCNNode) {
        if root.childNode(withName: "htFCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCIBees(on root: SCNNode) {
        if root.childNode(withName: "htFCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCIDew(on root: SCNNode) {
        if root.childNode(withName: "htFCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCIStone(on root: SCNNode) {
        if root.childNode(withName: "htFCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCISoil(on root: SCNNode) {
        if root.childNode(withName: "htFCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSweatBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCICloth(on root: SCNNode) {
        if root.childNode(withName: "htFCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSweatBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCIBase(on root: SCNNode) {
        if root.childNode(withName: "htFCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSweatBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSweatBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
