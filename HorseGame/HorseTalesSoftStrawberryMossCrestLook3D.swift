import SceneKit
import UIKit

/// Soft HT SoftStrawberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpwBlooms(on: root)
        addCpwStems(on: root)
        addCpwLeaves(on: root)
        addCpwBees(on: root)
        addCpwDew(on: root)
        addCpwGrass(on: root)
        addCpwButterfly(on: root)
        addCpwStone(on: root)
        addCpwSoil(on: root)
        addCpwCloth(on: root)
        addCpwBase(on: root)
        addCpwShadow(on: root)
        polishSoftStrawberryMossCrestMaterials(on: root)
    }

    private static func addCpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpwStems(on root: SCNNode) {
        if root.childNode(withName: "htCpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpwBees(on root: SCNNode) {
        if root.childNode(withName: "htCpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpwDew(on root: SCNNode) {
        if root.childNode(withName: "htCpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpwStone(on root: SCNNode) {
        if root.childNode(withName: "htCpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpwBase(on root: SCNNode) {
        if root.childNode(withName: "htCpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
