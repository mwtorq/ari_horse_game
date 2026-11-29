import SceneKit
import UIKit

/// Soft HT SoftLongPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLongPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLppBlooms(on: root)
        addLppStems(on: root)
        addLppLeaves(on: root)
        addLppBees(on: root)
        addLppDew(on: root)
        addLppGrass(on: root)
        addLppButterfly(on: root)
        addLppStone(on: root)
        addLppSoil(on: root)
        addLppCloth(on: root)
        addLppBase(on: root)
        addLppShadow(on: root)
        polishSoftLongPepperCrestMaterials(on: root)
    }

    private static func addLppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLongPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLppStems(on root: SCNNode) {
        if root.childNode(withName: "htLppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLongPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLongPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLppBees(on root: SCNNode) {
        if root.childNode(withName: "htLppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLongPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLppDew(on root: SCNNode) {
        if root.childNode(withName: "htLppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLongPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLppGrass(on root: SCNNode) {
        if root.childNode(withName: "htLppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLongPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLongPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLppStone(on root: SCNNode) {
        if root.childNode(withName: "htLppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLongPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLppSoil(on root: SCNNode) {
        if root.childNode(withName: "htLppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLongPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLppCloth(on root: SCNNode) {
        if root.childNode(withName: "htLppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLongPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLppBase(on root: SCNNode) {
        if root.childNode(withName: "htLppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLongPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLppShadow(on root: SCNNode) {
        if root.childNode(withName: "htLppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLppShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLongPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLongPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
