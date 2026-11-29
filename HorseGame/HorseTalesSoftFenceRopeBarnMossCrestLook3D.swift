import SceneKit
import UIKit

/// Soft HT SoftFenceRopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceRopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXIBlooms(on: root)
        addFXIStems(on: root)
        addFXILeaves(on: root)
        addFXIBees(on: root)
        addFXIDew(on: root)
        addFXIGrass(on: root)
        addFXIButterfly(on: root)
        addFXIStone(on: root)
        addFXISoil(on: root)
        addFXICloth(on: root)
        addFXIBase(on: root)
        addFXIShadow(on: root)
        polishSoftFenceRopeBarnMossCrestMaterials(on: root)
    }

    private static func addFXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceRopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXIStems(on root: SCNNode) {
        if root.childNode(withName: "htFXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceRopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceRopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXIBees(on root: SCNNode) {
        if root.childNode(withName: "htFXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceRopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXIDew(on root: SCNNode) {
        if root.childNode(withName: "htFXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceRopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceRopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceRopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXIStone(on root: SCNNode) {
        if root.childNode(withName: "htFXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceRopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXISoil(on root: SCNNode) {
        if root.childNode(withName: "htFXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceRopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXICloth(on root: SCNNode) {
        if root.childNode(withName: "htFXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceRopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXIBase(on root: SCNNode) {
        if root.childNode(withName: "htFXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceRopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceRopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceRopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
