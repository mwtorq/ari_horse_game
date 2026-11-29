import SceneKit
import UIKit

/// Soft HT SoftBarnConcreteAisleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnConcreteAisleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOTBlooms(on: root)
        addGOTStems(on: root)
        addGOTLeaves(on: root)
        addGOTBees(on: root)
        addGOTDew(on: root)
        addGOTGrass(on: root)
        addGOTButterfly(on: root)
        addGOTStone(on: root)
        addGOTSoil(on: root)
        addGOTCloth(on: root)
        addGOTBase(on: root)
        addGOTShadow(on: root)
        polishSoftBarnConcreteAisleMossCrestMaterials(on: root)
    }

    private static func addGOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnConcreteAisleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOTStems(on root: SCNNode) {
        if root.childNode(withName: "htGOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnConcreteAisleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnConcreteAisleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOTBees(on root: SCNNode) {
        if root.childNode(withName: "htGOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnConcreteAisleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOTDew(on root: SCNNode) {
        if root.childNode(withName: "htGOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnConcreteAisleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnConcreteAisleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnConcreteAisleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOTStone(on root: SCNNode) {
        if root.childNode(withName: "htGOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnConcreteAisleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnConcreteAisleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnConcreteAisleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOTBase(on root: SCNNode) {
        if root.childNode(withName: "htGOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnConcreteAisleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnConcreteAisleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnConcreteAisleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
