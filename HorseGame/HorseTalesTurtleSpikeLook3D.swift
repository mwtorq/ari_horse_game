import SceneKit
import UIKit

/// Soft HT TurtleSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTurtleSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addTspBlooms(on: root)
        addTspStems(on: root)
        addTspLeaves(on: root)
        addTspBees(on: root)
        addTspDew(on: root)
        addTspGrass(on: root)
        addTspButterfly(on: root)
        addTspStone(on: root)
        addTspSoil(on: root)
        addTspCloth(on: root)
        addTspBase(on: root)
        addTspShadow(on: root)
        polishTurtleSpikeMaterials(on: root)
    }

    private static func addTspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.turtleSpikeBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.18, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTspStems(on root: SCNNode) {
        if root.childNode(withName: "htTspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.turtleSpikeStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.09, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.turtleSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.21, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTspBees(on root: SCNNode) {
        if root.childNode(withName: "htTspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.turtleSpikeBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.28, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTspDew(on root: SCNNode) {
        if root.childNode(withName: "htTspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.turtleSpikeDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.1, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTspGrass(on root: SCNNode) {
        if root.childNode(withName: "htTspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.turtleSpikeGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.2, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.turtleSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.34, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTspStone(on root: SCNNode) {
        if root.childNode(withName: "htTspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.turtleSpikeStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTspSoil(on root: SCNNode) {
        if root.childNode(withName: "htTspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.turtleSpikeSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTspCloth(on root: SCNNode) {
        if root.childNode(withName: "htTspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.turtleSpikeCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTspBase(on root: SCNNode) {
        if root.childNode(withName: "htTspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.turtleSpikeBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTspShadow(on root: SCNNode) {
        if root.childNode(withName: "htTspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTspShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.turtleSpikeShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTurtleSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
