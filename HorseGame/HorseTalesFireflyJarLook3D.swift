import SceneKit
import UIKit

/// Soft HT FireflyJar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFireflyJarLook3D {

    static func applyAll(on root: SCNNode) {
        addFfjBlooms(on: root)
        addFfjStems(on: root)
        addFfjLeaves(on: root)
        addFfjBees(on: root)
        addFfjDew(on: root)
        addFfjGrass(on: root)
        addFfjButterfly(on: root)
        addFfjStone(on: root)
        addFfjSoil(on: root)
        addFfjCloth(on: root)
        addFfjBase(on: root)
        addFfjShadow(on: root)
        polishFireflyJarMaterials(on: root)
    }

    private static func addFfjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFfjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.fireflyJarBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.18, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfjStems(on root: SCNNode) {
        if root.childNode(withName: "htFfjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.fireflyJarStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.08, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFfjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.fireflyJarLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.21, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFfjBees(on root: SCNNode) {
        if root.childNode(withName: "htFfjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.fireflyJarBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.28, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfjDew(on root: SCNNode) {
        if root.childNode(withName: "htFfjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.fireflyJarDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.1, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFfjGrass(on root: SCNNode) {
        if root.childNode(withName: "htFfjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.fireflyJarGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.19999999999999998, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFfjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFfjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.fireflyJarButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.34, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfjStone(on root: SCNNode) {
        if root.childNode(withName: "htFfjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.fireflyJarStone(index: i)
            st.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfjSoil(on root: SCNNode) {
        if root.childNode(withName: "htFfjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.fireflyJarSoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFfjCloth(on root: SCNNode) {
        if root.childNode(withName: "htFfjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.fireflyJarCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFfjBase(on root: SCNNode) {
        if root.childNode(withName: "htFfjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.fireflyJarBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFfjShadow(on root: SCNNode) {
        if root.childNode(withName: "htFfjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfjShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.fireflyJarShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFireflyJarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
