import SceneKit
import UIKit

/// Soft HT SoftAloeVeraHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAloeVeraHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDOBlooms(on: root)
        addFDOStems(on: root)
        addFDOLeaves(on: root)
        addFDOBees(on: root)
        addFDODew(on: root)
        addFDOGrass(on: root)
        addFDOButterfly(on: root)
        addFDOStone(on: root)
        addFDOSoil(on: root)
        addFDOCloth(on: root)
        addFDOBase(on: root)
        addFDOShadow(on: root)
        polishSoftAloeVeraHoofMossCrestMaterials(on: root)
    }

    private static func addFDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAloeVeraHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDOStems(on root: SCNNode) {
        if root.childNode(withName: "htFDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAloeVeraHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAloeVeraHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDOBees(on root: SCNNode) {
        if root.childNode(withName: "htFDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAloeVeraHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDODew(on root: SCNNode) {
        if root.childNode(withName: "htFDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAloeVeraHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAloeVeraHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAloeVeraHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDOStone(on root: SCNNode) {
        if root.childNode(withName: "htFDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAloeVeraHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAloeVeraHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAloeVeraHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDOBase(on root: SCNNode) {
        if root.childNode(withName: "htFDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAloeVeraHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAloeVeraHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAloeVeraHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
