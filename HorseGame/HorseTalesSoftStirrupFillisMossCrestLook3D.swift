import SceneKit
import UIKit

/// Soft HT SoftStirrupFillisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupFillisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWKBlooms(on: root)
        addHWKStems(on: root)
        addHWKLeaves(on: root)
        addHWKBees(on: root)
        addHWKDew(on: root)
        addHWKGrass(on: root)
        addHWKButterfly(on: root)
        addHWKStone(on: root)
        addHWKSoil(on: root)
        addHWKCloth(on: root)
        addHWKBase(on: root)
        addHWKShadow(on: root)
        polishSoftStirrupFillisMossCrestMaterials(on: root)
    }

    private static func addHWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupFillisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWKStems(on root: SCNNode) {
        if root.childNode(withName: "htHWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupFillisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupFillisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWKBees(on root: SCNNode) {
        if root.childNode(withName: "htHWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupFillisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWKDew(on root: SCNNode) {
        if root.childNode(withName: "htHWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupFillisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupFillisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupFillisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWKStone(on root: SCNNode) {
        if root.childNode(withName: "htHWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupFillisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupFillisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupFillisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWKBase(on root: SCNNode) {
        if root.childNode(withName: "htHWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupFillisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupFillisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupFillisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
