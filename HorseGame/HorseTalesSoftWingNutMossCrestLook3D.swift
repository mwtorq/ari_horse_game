import SceneKit
import UIKit

/// Soft HT SoftWingNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWingNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPOBlooms(on: root)
        addCPOStems(on: root)
        addCPOLeaves(on: root)
        addCPOBees(on: root)
        addCPODew(on: root)
        addCPOGrass(on: root)
        addCPOButterfly(on: root)
        addCPOStone(on: root)
        addCPOSoil(on: root)
        addCPOCloth(on: root)
        addCPOBase(on: root)
        addCPOShadow(on: root)
        polishSoftWingNutMossCrestMaterials(on: root)
    }

    private static func addCPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWingNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPOStems(on root: SCNNode) {
        if root.childNode(withName: "htCPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWingNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWingNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPOBees(on root: SCNNode) {
        if root.childNode(withName: "htCPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWingNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPODew(on root: SCNNode) {
        if root.childNode(withName: "htCPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWingNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWingNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWingNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPOStone(on root: SCNNode) {
        if root.childNode(withName: "htCPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWingNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWingNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWingNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPOBase(on root: SCNNode) {
        if root.childNode(withName: "htCPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWingNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWingNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWingNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
