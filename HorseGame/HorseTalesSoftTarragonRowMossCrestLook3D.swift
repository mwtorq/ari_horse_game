import SceneKit
import UIKit

/// Soft HT SoftTarragonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTarragonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHIBlooms(on: root)
        addAHIStems(on: root)
        addAHILeaves(on: root)
        addAHIBees(on: root)
        addAHIDew(on: root)
        addAHIGrass(on: root)
        addAHIButterfly(on: root)
        addAHIStone(on: root)
        addAHISoil(on: root)
        addAHICloth(on: root)
        addAHIBase(on: root)
        addAHIShadow(on: root)
        polishSoftTarragonRowMossCrestMaterials(on: root)
    }

    private static func addAHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTarragonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHIStems(on root: SCNNode) {
        if root.childNode(withName: "htAHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTarragonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTarragonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHIBees(on root: SCNNode) {
        if root.childNode(withName: "htAHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTarragonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHIDew(on root: SCNNode) {
        if root.childNode(withName: "htAHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTarragonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTarragonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTarragonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHIStone(on root: SCNNode) {
        if root.childNode(withName: "htAHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTarragonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHISoil(on root: SCNNode) {
        if root.childNode(withName: "htAHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTarragonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHICloth(on root: SCNNode) {
        if root.childNode(withName: "htAHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTarragonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHIBase(on root: SCNNode) {
        if root.childNode(withName: "htAHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTarragonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTarragonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTarragonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
