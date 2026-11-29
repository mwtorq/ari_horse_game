import SceneKit
import UIKit

/// Soft HT SoftHayloftBaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftBaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTIBlooms(on: root)
        addGTIStems(on: root)
        addGTILeaves(on: root)
        addGTIBees(on: root)
        addGTIDew(on: root)
        addGTIGrass(on: root)
        addGTIButterfly(on: root)
        addGTIStone(on: root)
        addGTISoil(on: root)
        addGTICloth(on: root)
        addGTIBase(on: root)
        addGTIShadow(on: root)
        polishSoftHayloftBaleMossCrestMaterials(on: root)
    }

    private static func addGTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftBaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTIStems(on root: SCNNode) {
        if root.childNode(withName: "htGTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftBaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftBaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTIBees(on root: SCNNode) {
        if root.childNode(withName: "htGTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftBaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTIDew(on root: SCNNode) {
        if root.childNode(withName: "htGTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftBaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftBaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftBaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTIStone(on root: SCNNode) {
        if root.childNode(withName: "htGTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftBaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTISoil(on root: SCNNode) {
        if root.childNode(withName: "htGTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftBaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTICloth(on root: SCNNode) {
        if root.childNode(withName: "htGTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftBaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTIBase(on root: SCNNode) {
        if root.childNode(withName: "htGTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftBaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftBaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftBaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
