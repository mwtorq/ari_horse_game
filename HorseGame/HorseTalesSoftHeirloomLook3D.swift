import SceneKit
import UIKit

/// Soft HT SoftHeirloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeirloomLook3D {

    static func applyAll(on root: SCNNode) {{
        addHrlBlooms(on: root)
        addHrlStems(on: root)
        addHrlLeaves(on: root)
        addHrlBees(on: root)
        addHrlDew(on: root)
        addHrlGrass(on: root)
        addHrlButterfly(on: root)
        addHrlStone(on: root)
        addHrlSoil(on: root)
        addHrlCloth(on: root)
        addHrlBase(on: root)
        addHrlShadow(on: root)
        polishSoftHeirloomMaterials(on: root)
    }

    private static func addHrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeirloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrlStems(on root: SCNNode) {
        if root.childNode(withName: "htHrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeirloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeirloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrlBees(on root: SCNNode) {
        if root.childNode(withName: "htHrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeirloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrlDew(on root: SCNNode) {
        if root.childNode(withName: "htHrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeirloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeirloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeirloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrlStone(on root: SCNNode) {
        if root.childNode(withName: "htHrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeirloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeirloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeirloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrlBase(on root: SCNNode) {
        if root.childNode(withName: "htHrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeirloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeirloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeirloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
