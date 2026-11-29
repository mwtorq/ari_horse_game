import SceneKit
import UIKit

/// Soft HT SoftRadicchio accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadicchioLook3D {

    static func applyAll(on root: SCNNode) {
        addRdcBlooms(on: root)
        addRdcStems(on: root)
        addRdcLeaves(on: root)
        addRdcBees(on: root)
        addRdcDew(on: root)
        addRdcGrass(on: root)
        addRdcButterfly(on: root)
        addRdcStone(on: root)
        addRdcSoil(on: root)
        addRdcCloth(on: root)
        addRdcBase(on: root)
        addRdcShadow(on: root)
        polishSoftRadicchioMaterials(on: root)
    }

    private static func addRdcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRdcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadicchioBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdcStems(on root: SCNNode) {
        if root.childNode(withName: "htRdcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadicchioStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRdcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadicchioLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRdcBees(on root: SCNNode) {
        if root.childNode(withName: "htRdcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadicchioBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdcDew(on root: SCNNode) {
        if root.childNode(withName: "htRdcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadicchioDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRdcGrass(on root: SCNNode) {
        if root.childNode(withName: "htRdcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadicchioGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRdcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRdcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadicchioButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdcStone(on root: SCNNode) {
        if root.childNode(withName: "htRdcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadicchioStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdcSoil(on root: SCNNode) {
        if root.childNode(withName: "htRdcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadicchioSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdcCloth(on root: SCNNode) {
        if root.childNode(withName: "htRdcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadicchioCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdcBase(on root: SCNNode) {
        if root.childNode(withName: "htRdcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadicchioBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdcShadow(on root: SCNNode) {
        if root.childNode(withName: "htRdcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadicchioShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadicchioMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
