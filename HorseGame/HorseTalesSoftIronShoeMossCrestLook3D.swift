import SceneKit
import UIKit

/// Soft HT SoftIronShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFYBlooms(on: root)
        addCFYStems(on: root)
        addCFYLeaves(on: root)
        addCFYBees(on: root)
        addCFYDew(on: root)
        addCFYGrass(on: root)
        addCFYButterfly(on: root)
        addCFYStone(on: root)
        addCFYSoil(on: root)
        addCFYCloth(on: root)
        addCFYBase(on: root)
        addCFYShadow(on: root)
        polishSoftIronShoeMossCrestMaterials(on: root)
    }

    private static func addCFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFYStems(on root: SCNNode) {
        if root.childNode(withName: "htCFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFYBees(on root: SCNNode) {
        if root.childNode(withName: "htCFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFYDew(on root: SCNNode) {
        if root.childNode(withName: "htCFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFYStone(on root: SCNNode) {
        if root.childNode(withName: "htCFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIronShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIronShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFYBase(on root: SCNNode) {
        if root.childNode(withName: "htCFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIronShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIronShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
