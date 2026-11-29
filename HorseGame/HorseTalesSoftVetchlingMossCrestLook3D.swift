import SceneKit
import UIKit

/// Soft HT SoftVetchlingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetchlingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAGBlooms(on: root)
        addAAGStems(on: root)
        addAAGLeaves(on: root)
        addAAGBees(on: root)
        addAAGDew(on: root)
        addAAGGrass(on: root)
        addAAGButterfly(on: root)
        addAAGStone(on: root)
        addAAGSoil(on: root)
        addAAGCloth(on: root)
        addAAGBase(on: root)
        addAAGShadow(on: root)
        polishSoftVetchlingMossCrestMaterials(on: root)
    }

    private static func addAAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetchlingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAGStems(on root: SCNNode) {
        if root.childNode(withName: "htAAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetchlingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetchlingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAGBees(on root: SCNNode) {
        if root.childNode(withName: "htAAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetchlingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAGDew(on root: SCNNode) {
        if root.childNode(withName: "htAAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetchlingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetchlingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetchlingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAGStone(on root: SCNNode) {
        if root.childNode(withName: "htAAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetchlingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetchlingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetchlingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAGBase(on root: SCNNode) {
        if root.childNode(withName: "htAAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetchlingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetchlingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetchlingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
