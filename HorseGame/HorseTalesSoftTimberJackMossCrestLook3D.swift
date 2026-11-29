import SceneKit
import UIKit

/// Soft HT SoftTimberJackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimberJackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKLBlooms(on: root)
        addDKLStems(on: root)
        addDKLLeaves(on: root)
        addDKLBees(on: root)
        addDKLDew(on: root)
        addDKLGrass(on: root)
        addDKLButterfly(on: root)
        addDKLStone(on: root)
        addDKLSoil(on: root)
        addDKLCloth(on: root)
        addDKLBase(on: root)
        addDKLShadow(on: root)
        polishSoftTimberJackMossCrestMaterials(on: root)
    }

    private static func addDKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimberJackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKLStems(on root: SCNNode) {
        if root.childNode(withName: "htDKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimberJackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimberJackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKLBees(on root: SCNNode) {
        if root.childNode(withName: "htDKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimberJackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKLDew(on root: SCNNode) {
        if root.childNode(withName: "htDKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimberJackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimberJackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimberJackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKLStone(on root: SCNNode) {
        if root.childNode(withName: "htDKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimberJackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTimberJackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTimberJackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKLBase(on root: SCNNode) {
        if root.childNode(withName: "htDKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTimberJackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTimberJackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimberJackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
