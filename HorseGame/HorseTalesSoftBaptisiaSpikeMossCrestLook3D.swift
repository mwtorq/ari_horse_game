import SceneKit
import UIKit

/// Soft HT SoftBaptisiaSpikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaSpikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAEBlooms(on: root)
        addAAEStems(on: root)
        addAAELeaves(on: root)
        addAAEBees(on: root)
        addAAEDew(on: root)
        addAAEGrass(on: root)
        addAAEButterfly(on: root)
        addAAEStone(on: root)
        addAAESoil(on: root)
        addAAECloth(on: root)
        addAAEBase(on: root)
        addAAEShadow(on: root)
        polishSoftBaptisiaSpikeMossCrestMaterials(on: root)
    }

    private static func addAAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaSpikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAEStems(on root: SCNNode) {
        if root.childNode(withName: "htAAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaSpikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaSpikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAEBees(on root: SCNNode) {
        if root.childNode(withName: "htAAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaSpikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAEDew(on root: SCNNode) {
        if root.childNode(withName: "htAAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaSpikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaSpikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaSpikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAEStone(on root: SCNNode) {
        if root.childNode(withName: "htAAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaSpikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAESoil(on root: SCNNode) {
        if root.childNode(withName: "htAAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaptisiaSpikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAECloth(on root: SCNNode) {
        if root.childNode(withName: "htAAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaptisiaSpikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAEBase(on root: SCNNode) {
        if root.childNode(withName: "htAAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaptisiaSpikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBaptisiaSpikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaSpikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
