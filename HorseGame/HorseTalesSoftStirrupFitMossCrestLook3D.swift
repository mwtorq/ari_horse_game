import SceneKit
import UIKit

/// Soft HT SoftStirrupFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXABlooms(on: root)
        addHXAStems(on: root)
        addHXALeaves(on: root)
        addHXABees(on: root)
        addHXADew(on: root)
        addHXAGrass(on: root)
        addHXAButterfly(on: root)
        addHXAStone(on: root)
        addHXASoil(on: root)
        addHXACloth(on: root)
        addHXABase(on: root)
        addHXAShadow(on: root)
        polishSoftStirrupFitMossCrestMaterials(on: root)
    }

    private static func addHXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXAStems(on root: SCNNode) {
        if root.childNode(withName: "htHXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXABees(on root: SCNNode) {
        if root.childNode(withName: "htHXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXADew(on root: SCNNode) {
        if root.childNode(withName: "htHXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXAStone(on root: SCNNode) {
        if root.childNode(withName: "htHXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXASoil(on root: SCNNode) {
        if root.childNode(withName: "htHXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXACloth(on root: SCNNode) {
        if root.childNode(withName: "htHXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXABase(on root: SCNNode) {
        if root.childNode(withName: "htHXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
