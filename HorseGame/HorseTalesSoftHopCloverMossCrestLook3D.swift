import SceneKit
import UIKit

/// Soft HT SoftHopCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHopCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAANBlooms(on: root)
        addAANStems(on: root)
        addAANLeaves(on: root)
        addAANBees(on: root)
        addAANDew(on: root)
        addAANGrass(on: root)
        addAANButterfly(on: root)
        addAANStone(on: root)
        addAANSoil(on: root)
        addAANCloth(on: root)
        addAANBase(on: root)
        addAANShadow(on: root)
        polishSoftHopCloverMossCrestMaterials(on: root)
    }

    private static func addAANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHopCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAANStems(on root: SCNNode) {
        if root.childNode(withName: "htAANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHopCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHopCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAANBees(on root: SCNNode) {
        if root.childNode(withName: "htAANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHopCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAANDew(on root: SCNNode) {
        if root.childNode(withName: "htAANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHopCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAANGrass(on root: SCNNode) {
        if root.childNode(withName: "htAANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHopCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHopCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAANStone(on root: SCNNode) {
        if root.childNode(withName: "htAANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHopCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAANSoil(on root: SCNNode) {
        if root.childNode(withName: "htAANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAANCloth(on root: SCNNode) {
        if root.childNode(withName: "htAANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAANBase(on root: SCNNode) {
        if root.childNode(withName: "htAANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAANShadow(on root: SCNNode) {
        if root.childNode(withName: "htAANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAANShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHopCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
