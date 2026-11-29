import SceneKit
import UIKit

/// Soft HT SoftSafetyGogglesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyGogglesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXLBlooms(on: root)
        addCXLStems(on: root)
        addCXLLeaves(on: root)
        addCXLBees(on: root)
        addCXLDew(on: root)
        addCXLGrass(on: root)
        addCXLButterfly(on: root)
        addCXLStone(on: root)
        addCXLSoil(on: root)
        addCXLCloth(on: root)
        addCXLBase(on: root)
        addCXLShadow(on: root)
        polishSoftSafetyGogglesMossCrestMaterials(on: root)
    }

    private static func addCXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyGogglesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXLStems(on root: SCNNode) {
        if root.childNode(withName: "htCXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyGogglesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyGogglesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXLBees(on root: SCNNode) {
        if root.childNode(withName: "htCXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyGogglesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXLDew(on root: SCNNode) {
        if root.childNode(withName: "htCXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyGogglesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyGogglesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyGogglesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXLStone(on root: SCNNode) {
        if root.childNode(withName: "htCXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyGogglesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyGogglesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyGogglesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXLBase(on root: SCNNode) {
        if root.childNode(withName: "htCXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyGogglesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyGogglesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyGogglesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
