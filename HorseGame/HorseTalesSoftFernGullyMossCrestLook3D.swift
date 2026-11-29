import SceneKit
import UIKit

/// Soft HT SoftFernGullyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFernGullyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQOBlooms(on: root)
        addAQOStems(on: root)
        addAQOLeaves(on: root)
        addAQOBees(on: root)
        addAQODew(on: root)
        addAQOGrass(on: root)
        addAQOButterfly(on: root)
        addAQOStone(on: root)
        addAQOSoil(on: root)
        addAQOCloth(on: root)
        addAQOBase(on: root)
        addAQOShadow(on: root)
        polishSoftFernGullyMossCrestMaterials(on: root)
    }

    private static func addAQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFernGullyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQOStems(on root: SCNNode) {
        if root.childNode(withName: "htAQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFernGullyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFernGullyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQOBees(on root: SCNNode) {
        if root.childNode(withName: "htAQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFernGullyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQODew(on root: SCNNode) {
        if root.childNode(withName: "htAQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFernGullyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFernGullyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFernGullyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQOStone(on root: SCNNode) {
        if root.childNode(withName: "htAQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFernGullyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFernGullyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFernGullyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQOBase(on root: SCNNode) {
        if root.childNode(withName: "htAQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFernGullyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFernGullyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFernGullyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
