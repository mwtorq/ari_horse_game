import SceneKit
import UIKit

/// Soft HT SoftMache accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMacheLook3D {

    static func applyAll(on root: SCNNode) {
        addMchBlooms(on: root)
        addMchStems(on: root)
        addMchLeaves(on: root)
        addMchBees(on: root)
        addMchDew(on: root)
        addMchGrass(on: root)
        addMchButterfly(on: root)
        addMchStone(on: root)
        addMchSoil(on: root)
        addMchCloth(on: root)
        addMchBase(on: root)
        addMchShadow(on: root)
        polishSoftMacheMaterials(on: root)
    }

    private static func addMchBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMchBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMacheBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMchStems(on root: SCNNode) {
        if root.childNode(withName: "htMchStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMacheStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMchLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMchLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMacheLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMchBees(on root: SCNNode) {
        if root.childNode(withName: "htMchBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMacheBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMchDew(on root: SCNNode) {
        if root.childNode(withName: "htMchDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMacheDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMchGrass(on root: SCNNode) {
        if root.childNode(withName: "htMchGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMacheGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMchButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMchButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMacheButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMchStone(on root: SCNNode) {
        if root.childNode(withName: "htMchStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMacheStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMchSoil(on root: SCNNode) {
        if root.childNode(withName: "htMchSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacheSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMchCloth(on root: SCNNode) {
        if root.childNode(withName: "htMchCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacheCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMchBase(on root: SCNNode) {
        if root.childNode(withName: "htMchBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacheBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMchShadow(on root: SCNNode) {
        if root.childNode(withName: "htMchShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMchShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMacheShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMacheMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
