import SceneKit
import UIKit

/// Soft HT SoftLooseRingSnaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLooseRingSnaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHZBlooms(on: root)
        addFHZStems(on: root)
        addFHZLeaves(on: root)
        addFHZBees(on: root)
        addFHZDew(on: root)
        addFHZGrass(on: root)
        addFHZButterfly(on: root)
        addFHZStone(on: root)
        addFHZSoil(on: root)
        addFHZCloth(on: root)
        addFHZBase(on: root)
        addFHZShadow(on: root)
        polishSoftLooseRingSnaffleMossCrestMaterials(on: root)
    }

    private static func addFHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLooseRingSnaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHZStems(on root: SCNNode) {
        if root.childNode(withName: "htFHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLooseRingSnaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLooseRingSnaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHZBees(on root: SCNNode) {
        if root.childNode(withName: "htFHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLooseRingSnaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHZDew(on root: SCNNode) {
        if root.childNode(withName: "htFHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLooseRingSnaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLooseRingSnaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLooseRingSnaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHZStone(on root: SCNNode) {
        if root.childNode(withName: "htFHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLooseRingSnaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLooseRingSnaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLooseRingSnaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHZBase(on root: SCNNode) {
        if root.childNode(withName: "htFHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLooseRingSnaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLooseRingSnaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLooseRingSnaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
