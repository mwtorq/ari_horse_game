import SceneKit
import UIKit

/// Soft HT SoftFlangeToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlangeToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETYBlooms(on: root)
        addETYStems(on: root)
        addETYLeaves(on: root)
        addETYBees(on: root)
        addETYDew(on: root)
        addETYGrass(on: root)
        addETYButterfly(on: root)
        addETYStone(on: root)
        addETYSoil(on: root)
        addETYCloth(on: root)
        addETYBase(on: root)
        addETYShadow(on: root)
        polishSoftFlangeToolMossCrestMaterials(on: root)
    }

    private static func addETYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlangeToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETYStems(on root: SCNNode) {
        if root.childNode(withName: "htETYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlangeToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlangeToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETYBees(on root: SCNNode) {
        if root.childNode(withName: "htETYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlangeToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETYDew(on root: SCNNode) {
        if root.childNode(withName: "htETYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlangeToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETYGrass(on root: SCNNode) {
        if root.childNode(withName: "htETYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlangeToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlangeToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETYStone(on root: SCNNode) {
        if root.childNode(withName: "htETYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlangeToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETYSoil(on root: SCNNode) {
        if root.childNode(withName: "htETYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlangeToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETYCloth(on root: SCNNode) {
        if root.childNode(withName: "htETYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlangeToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETYBase(on root: SCNNode) {
        if root.childNode(withName: "htETYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlangeToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETYShadow(on root: SCNNode) {
        if root.childNode(withName: "htETYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlangeToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlangeToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
