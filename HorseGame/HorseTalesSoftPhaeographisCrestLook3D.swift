import SceneKit
import UIKit

/// Soft HT SoftPhaeographisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhaeographisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmiBlooms(on: root)
        addKmiStems(on: root)
        addKmiLeaves(on: root)
        addKmiBees(on: root)
        addKmiDew(on: root)
        addKmiGrass(on: root)
        addKmiButterfly(on: root)
        addKmiStone(on: root)
        addKmiSoil(on: root)
        addKmiCloth(on: root)
        addKmiBase(on: root)
        addKmiShadow(on: root)
        polishSoftPhaeographisCrestMaterials(on: root)
    }

    private static func addKmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhaeographisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmiStems(on root: SCNNode) {
        if root.childNode(withName: "htKmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhaeographisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhaeographisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmiBees(on root: SCNNode) {
        if root.childNode(withName: "htKmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhaeographisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmiDew(on root: SCNNode) {
        if root.childNode(withName: "htKmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhaeographisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhaeographisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhaeographisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmiStone(on root: SCNNode) {
        if root.childNode(withName: "htKmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhaeographisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhaeographisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhaeographisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmiBase(on root: SCNNode) {
        if root.childNode(withName: "htKmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhaeographisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhaeographisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhaeographisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
