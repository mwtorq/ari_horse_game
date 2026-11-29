import SceneKit
import UIKit

/// Soft HT SoftSprayMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprayMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZYBlooms(on: root)
        addCZYStems(on: root)
        addCZYLeaves(on: root)
        addCZYBees(on: root)
        addCZYDew(on: root)
        addCZYGrass(on: root)
        addCZYButterfly(on: root)
        addCZYStone(on: root)
        addCZYSoil(on: root)
        addCZYCloth(on: root)
        addCZYBase(on: root)
        addCZYShadow(on: root)
        polishSoftSprayMarkMossCrestMaterials(on: root)
    }

    private static func addCZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprayMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZYStems(on root: SCNNode) {
        if root.childNode(withName: "htCZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprayMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprayMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZYBees(on root: SCNNode) {
        if root.childNode(withName: "htCZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprayMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZYDew(on root: SCNNode) {
        if root.childNode(withName: "htCZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprayMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprayMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprayMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZYStone(on root: SCNNode) {
        if root.childNode(withName: "htCZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprayMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSprayMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSprayMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZYBase(on root: SCNNode) {
        if root.childNode(withName: "htCZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSprayMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSprayMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprayMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
