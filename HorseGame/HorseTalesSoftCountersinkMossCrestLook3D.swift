import SceneKit
import UIKit

/// Soft HT SoftCountersinkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCountersinkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEABlooms(on: root)
        addDEAStems(on: root)
        addDEALeaves(on: root)
        addDEABees(on: root)
        addDEADew(on: root)
        addDEAGrass(on: root)
        addDEAButterfly(on: root)
        addDEAStone(on: root)
        addDEASoil(on: root)
        addDEACloth(on: root)
        addDEABase(on: root)
        addDEAShadow(on: root)
        polishSoftCountersinkMossCrestMaterials(on: root)
    }

    private static func addDEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCountersinkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEAStems(on root: SCNNode) {
        if root.childNode(withName: "htDEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCountersinkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCountersinkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEABees(on root: SCNNode) {
        if root.childNode(withName: "htDEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCountersinkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEADew(on root: SCNNode) {
        if root.childNode(withName: "htDEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCountersinkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCountersinkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCountersinkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEAStone(on root: SCNNode) {
        if root.childNode(withName: "htDEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCountersinkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEASoil(on root: SCNNode) {
        if root.childNode(withName: "htDEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCountersinkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEACloth(on root: SCNNode) {
        if root.childNode(withName: "htDEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCountersinkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEABase(on root: SCNNode) {
        if root.childNode(withName: "htDEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCountersinkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCountersinkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCountersinkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
