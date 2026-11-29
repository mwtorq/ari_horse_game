import SceneKit
import UIKit

/// Soft HT SoftCirclipPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCirclipPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXABlooms(on: root)
        addCXAStems(on: root)
        addCXALeaves(on: root)
        addCXABees(on: root)
        addCXADew(on: root)
        addCXAGrass(on: root)
        addCXAButterfly(on: root)
        addCXAStone(on: root)
        addCXASoil(on: root)
        addCXACloth(on: root)
        addCXABase(on: root)
        addCXAShadow(on: root)
        polishSoftCirclipPliersMossCrestMaterials(on: root)
    }

    private static func addCXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCirclipPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXAStems(on root: SCNNode) {
        if root.childNode(withName: "htCXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCirclipPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCirclipPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXABees(on root: SCNNode) {
        if root.childNode(withName: "htCXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCirclipPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXADew(on root: SCNNode) {
        if root.childNode(withName: "htCXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCirclipPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCirclipPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCirclipPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXAStone(on root: SCNNode) {
        if root.childNode(withName: "htCXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCirclipPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXASoil(on root: SCNNode) {
        if root.childNode(withName: "htCXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCirclipPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXACloth(on root: SCNNode) {
        if root.childNode(withName: "htCXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCirclipPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXABase(on root: SCNNode) {
        if root.childNode(withName: "htCXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCirclipPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCirclipPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCirclipPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
