import SceneKit
import UIKit

/// Soft HT SoftAwardRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAABlooms(on: root)
        addJAAStems(on: root)
        addJAALeaves(on: root)
        addJAABees(on: root)
        addJAADew(on: root)
        addJAAGrass(on: root)
        addJAAButterfly(on: root)
        addJAAStone(on: root)
        addJAASoil(on: root)
        addJAACloth(on: root)
        addJAABase(on: root)
        addJAAShadow(on: root)
        polishSoftAwardRedBarnMossCrestMaterials(on: root)
    }

    private static func addJAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAAStems(on root: SCNNode) {
        if root.childNode(withName: "htJAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAABees(on root: SCNNode) {
        if root.childNode(withName: "htJAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAADew(on root: SCNNode) {
        if root.childNode(withName: "htJAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAAStone(on root: SCNNode) {
        if root.childNode(withName: "htJAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAASoil(on root: SCNNode) {
        if root.childNode(withName: "htJAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAACloth(on root: SCNNode) {
        if root.childNode(withName: "htJAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAABase(on root: SCNNode) {
        if root.childNode(withName: "htJAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
