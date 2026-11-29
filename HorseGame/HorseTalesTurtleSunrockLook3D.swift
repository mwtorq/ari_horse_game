import SceneKit
import UIKit

/// Soft HT TurtleSunrock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTurtleSunrockLook3D {

    static func applyAll(on root: SCNNode) {
        addTsrBlooms(on: root)
        addTsrStems(on: root)
        addTsrLeaves(on: root)
        addTsrBees(on: root)
        addTsrDew(on: root)
        addTsrGrass(on: root)
        addTsrButterfly(on: root)
        addTsrStone(on: root)
        addTsrSoil(on: root)
        addTsrCloth(on: root)
        addTsrBase(on: root)
        addTsrShadow(on: root)
        polishTurtleSunrockMaterials(on: root)
    }

    private static func addTsrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTsrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.turtleSunrockBloom(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.08, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsrStems(on root: SCNNode) {
        if root.childNode(withName: "htTsrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.turtleSunrockStem(index: i)
            st.position = SCNVector3(p.x + 0.8 + Float(i % 4) * 0.12, 0.04, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTsrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.turtleSunrockLeaf(index: i)
            l.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.11, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTsrBees(on root: SCNNode) {
        if root.childNode(withName: "htTsrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.turtleSunrockBee(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.12, 0.16, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsrDew(on root: SCNNode) {
        if root.childNode(withName: "htTsrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.turtleSunrockDew(index: i)
            d.position = SCNVector3(p.x + 0.8500000000000001 + Float(i) * 0.08, 0.05, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTsrGrass(on root: SCNNode) {
        if root.childNode(withName: "htTsrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.turtleSunrockGrass(index: i)
            g.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.1, 0.1, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTsrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTsrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.turtleSunrockButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.2, 0.22, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsrStone(on root: SCNNode) {
        if root.childNode(withName: "htTsrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.turtleSunrockStone(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsrSoil(on root: SCNNode) {
        if root.childNode(withName: "htTsrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.turtleSunrockSoil()
        so.position = SCNVector3(p.x + 0.9500000000000001, 0.03, p.z + 0.65)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTsrCloth(on root: SCNNode) {
        if root.childNode(withName: "htTsrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.turtleSunrockCloth()
        c.position = SCNVector3(p.x + 0.9500000000000001, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTsrBase(on root: SCNNode) {
        if root.childNode(withName: "htTsrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.turtleSunrockBase()
        b.position = SCNVector3(p.x + 0.9500000000000001, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTsrShadow(on root: SCNNode) {
        if root.childNode(withName: "htTsrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsrShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.turtleSunrockShadow()
        sh.position = SCNVector3(p.x + 0.9500000000000001, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTurtleSunrockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
