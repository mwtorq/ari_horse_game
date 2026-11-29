import SceneKit
import UIKit

/// Soft HT SoftCubanelleBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCubanelleBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMmmBlooms(on: root)
        addMmmStems(on: root)
        addMmmLeaves(on: root)
        addMmmBees(on: root)
        addMmmDew(on: root)
        addMmmGrass(on: root)
        addMmmButterfly(on: root)
        addMmmStone(on: root)
        addMmmSoil(on: root)
        addMmmCloth(on: root)
        addMmmBase(on: root)
        addMmmShadow(on: root)
        polishSoftCubanelleBloomCrestMaterials(on: root)
    }

    private static func addMmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCubanelleBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmmStems(on root: SCNNode) {
        if root.childNode(withName: "htMmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCubanelleBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCubanelleBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmmBees(on root: SCNNode) {
        if root.childNode(withName: "htMmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCubanelleBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmmDew(on root: SCNNode) {
        if root.childNode(withName: "htMmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCubanelleBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCubanelleBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCubanelleBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmmStone(on root: SCNNode) {
        if root.childNode(withName: "htMmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCubanelleBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCubanelleBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCubanelleBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmmBase(on root: SCNNode) {
        if root.childNode(withName: "htMmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCubanelleBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCubanelleBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCubanelleBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
