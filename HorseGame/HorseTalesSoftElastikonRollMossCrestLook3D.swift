import SceneKit
import UIKit

/// Soft HT SoftElastikonRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElastikonRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIIBlooms(on: root)
        addCIIStems(on: root)
        addCIILeaves(on: root)
        addCIIBees(on: root)
        addCIIDew(on: root)
        addCIIGrass(on: root)
        addCIIButterfly(on: root)
        addCIIStone(on: root)
        addCIISoil(on: root)
        addCIICloth(on: root)
        addCIIBase(on: root)
        addCIIShadow(on: root)
        polishSoftElastikonRollMossCrestMaterials(on: root)
    }

    private static func addCIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softElastikonRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIIStems(on root: SCNNode) {
        if root.childNode(withName: "htCIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softElastikonRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softElastikonRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIIBees(on root: SCNNode) {
        if root.childNode(withName: "htCIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softElastikonRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIIDew(on root: SCNNode) {
        if root.childNode(withName: "htCIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softElastikonRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softElastikonRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softElastikonRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIIStone(on root: SCNNode) {
        if root.childNode(withName: "htCIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softElastikonRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIISoil(on root: SCNNode) {
        if root.childNode(withName: "htCIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIICloth(on root: SCNNode) {
        if root.childNode(withName: "htCIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIIBase(on root: SCNNode) {
        if root.childNode(withName: "htCIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElastikonRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
