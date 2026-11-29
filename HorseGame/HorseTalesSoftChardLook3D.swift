import SceneKit
import UIKit

/// Soft HT SoftChard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChardLook3D {

    static func applyAll(on root: SCNNode) {
        addChdBlooms(on: root)
        addChdStems(on: root)
        addChdLeaves(on: root)
        addChdBees(on: root)
        addChdDew(on: root)
        addChdGrass(on: root)
        addChdButterfly(on: root)
        addChdStone(on: root)
        addChdSoil(on: root)
        addChdCloth(on: root)
        addChdBase(on: root)
        addChdShadow(on: root)
        polishSoftChardMaterials(on: root)
    }

    private static func addChdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChardBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChdStems(on root: SCNNode) {
        if root.childNode(withName: "htChdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChardStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChardLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChdBees(on root: SCNNode) {
        if root.childNode(withName: "htChdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChardBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChdDew(on root: SCNNode) {
        if root.childNode(withName: "htChdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChardDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChdGrass(on root: SCNNode) {
        if root.childNode(withName: "htChdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChardGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChardButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChdStone(on root: SCNNode) {
        if root.childNode(withName: "htChdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChardStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChdSoil(on root: SCNNode) {
        if root.childNode(withName: "htChdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChardSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChdCloth(on root: SCNNode) {
        if root.childNode(withName: "htChdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChardCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChdBase(on root: SCNNode) {
        if root.childNode(withName: "htChdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChardBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChdShadow(on root: SCNNode) {
        if root.childNode(withName: "htChdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChardShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChardMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
