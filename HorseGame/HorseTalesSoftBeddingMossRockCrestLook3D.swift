import SceneKit
import UIKit

/// Soft HT SoftBeddingMossRockCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeddingMossRockCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGyeBlooms(on: root)
        addGyeStems(on: root)
        addGyeLeaves(on: root)
        addGyeBees(on: root)
        addGyeDew(on: root)
        addGyeGrass(on: root)
        addGyeButterfly(on: root)
        addGyeStone(on: root)
        addGyeSoil(on: root)
        addGyeCloth(on: root)
        addGyeBase(on: root)
        addGyeShadow(on: root)
        polishSoftBeddingMossRockCrestMaterials(on: root)
    }

    private static func addGyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeddingMossRockCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyeStems(on root: SCNNode) {
        if root.childNode(withName: "htGyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeddingMossRockCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeddingMossRockCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGyeBees(on root: SCNNode) {
        if root.childNode(withName: "htGyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeddingMossRockCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyeDew(on root: SCNNode) {
        if root.childNode(withName: "htGyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeddingMossRockCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htGyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeddingMossRockCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeddingMossRockCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGyeStone(on root: SCNNode) {
        if root.childNode(withName: "htGyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeddingMossRockCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htGyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeddingMossRockCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htGyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeddingMossRockCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyeBase(on root: SCNNode) {
        if root.childNode(withName: "htGyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeddingMossRockCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htGyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGyeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeddingMossRockCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeddingMossRockCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
