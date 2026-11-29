import SceneKit
import UIKit

/// Soft HT SoftArugula accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArugulaLook3D {

    static func applyAll(on root: SCNNode) {
        addArgBlooms(on: root)
        addArgStems(on: root)
        addArgLeaves(on: root)
        addArgBees(on: root)
        addArgDew(on: root)
        addArgGrass(on: root)
        addArgButterfly(on: root)
        addArgStone(on: root)
        addArgSoil(on: root)
        addArgCloth(on: root)
        addArgBase(on: root)
        addArgShadow(on: root)
        polishSoftArugulaMaterials(on: root)
    }

    private static func addArgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArugulaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArgStems(on root: SCNNode) {
        if root.childNode(withName: "htArgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArugulaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htArgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArugulaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addArgBees(on root: SCNNode) {
        if root.childNode(withName: "htArgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArugulaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArgDew(on root: SCNNode) {
        if root.childNode(withName: "htArgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArugulaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addArgGrass(on root: SCNNode) {
        if root.childNode(withName: "htArgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArugulaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addArgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htArgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArugulaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArgStone(on root: SCNNode) {
        if root.childNode(withName: "htArgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArugulaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArgSoil(on root: SCNNode) {
        if root.childNode(withName: "htArgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArugulaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArgCloth(on root: SCNNode) {
        if root.childNode(withName: "htArgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArugulaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArgBase(on root: SCNNode) {
        if root.childNode(withName: "htArgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArugulaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArgShadow(on root: SCNNode) {
        if root.childNode(withName: "htArgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArugulaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArugulaMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
