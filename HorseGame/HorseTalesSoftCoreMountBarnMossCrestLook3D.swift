import SceneKit
import UIKit

/// Soft HT SoftCoreMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYGBlooms(on: root)
        addJYGStems(on: root)
        addJYGLeaves(on: root)
        addJYGBees(on: root)
        addJYGDew(on: root)
        addJYGGrass(on: root)
        addJYGButterfly(on: root)
        addJYGStone(on: root)
        addJYGSoil(on: root)
        addJYGCloth(on: root)
        addJYGBase(on: root)
        addJYGShadow(on: root)
        polishSoftCoreMountBarnMossCrestMaterials(on: root)
    }

    private static func addJYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYGStems(on root: SCNNode) {
        if root.childNode(withName: "htJYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYGBees(on root: SCNNode) {
        if root.childNode(withName: "htJYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYGDew(on root: SCNNode) {
        if root.childNode(withName: "htJYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYGStone(on root: SCNNode) {
        if root.childNode(withName: "htJYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYGBase(on root: SCNNode) {
        if root.childNode(withName: "htJYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
