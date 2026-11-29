import SceneKit
import UIKit

/// Soft HT SoftHazelTunnelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHazelTunnelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPDBlooms(on: root)
        addAPDStems(on: root)
        addAPDLeaves(on: root)
        addAPDBees(on: root)
        addAPDDew(on: root)
        addAPDGrass(on: root)
        addAPDButterfly(on: root)
        addAPDStone(on: root)
        addAPDSoil(on: root)
        addAPDCloth(on: root)
        addAPDBase(on: root)
        addAPDShadow(on: root)
        polishSoftHazelTunnelMossCrestMaterials(on: root)
    }

    private static func addAPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHazelTunnelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPDStems(on root: SCNNode) {
        if root.childNode(withName: "htAPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHazelTunnelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHazelTunnelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPDBees(on root: SCNNode) {
        if root.childNode(withName: "htAPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHazelTunnelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPDDew(on root: SCNNode) {
        if root.childNode(withName: "htAPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHazelTunnelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHazelTunnelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHazelTunnelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPDStone(on root: SCNNode) {
        if root.childNode(withName: "htAPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHazelTunnelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHazelTunnelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHazelTunnelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPDBase(on root: SCNNode) {
        if root.childNode(withName: "htAPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHazelTunnelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHazelTunnelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHazelTunnelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
