import SceneKit
import UIKit

/// Soft HT SoftGroundPoleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundPoleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLZBlooms(on: root)
        addFLZStems(on: root)
        addFLZLeaves(on: root)
        addFLZBees(on: root)
        addFLZDew(on: root)
        addFLZGrass(on: root)
        addFLZButterfly(on: root)
        addFLZStone(on: root)
        addFLZSoil(on: root)
        addFLZCloth(on: root)
        addFLZBase(on: root)
        addFLZShadow(on: root)
        polishSoftGroundPoleBarnMossCrestMaterials(on: root)
    }

    private static func addFLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundPoleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLZStems(on root: SCNNode) {
        if root.childNode(withName: "htFLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundPoleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundPoleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLZBees(on root: SCNNode) {
        if root.childNode(withName: "htFLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundPoleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLZDew(on root: SCNNode) {
        if root.childNode(withName: "htFLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundPoleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundPoleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundPoleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLZStone(on root: SCNNode) {
        if root.childNode(withName: "htFLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundPoleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPoleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPoleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLZBase(on root: SCNNode) {
        if root.childNode(withName: "htFLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPoleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPoleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundPoleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
