import SceneKit
import UIKit

/// Soft HT SoftPilotBearingPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPilotBearingPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETFBlooms(on: root)
        addETFStems(on: root)
        addETFLeaves(on: root)
        addETFBees(on: root)
        addETFDew(on: root)
        addETFGrass(on: root)
        addETFButterfly(on: root)
        addETFStone(on: root)
        addETFSoil(on: root)
        addETFCloth(on: root)
        addETFBase(on: root)
        addETFShadow(on: root)
        polishSoftPilotBearingPullerMossCrestMaterials(on: root)
    }

    private static func addETFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPilotBearingPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETFStems(on root: SCNNode) {
        if root.childNode(withName: "htETFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPilotBearingPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPilotBearingPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETFBees(on root: SCNNode) {
        if root.childNode(withName: "htETFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPilotBearingPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETFDew(on root: SCNNode) {
        if root.childNode(withName: "htETFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPilotBearingPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETFGrass(on root: SCNNode) {
        if root.childNode(withName: "htETFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPilotBearingPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPilotBearingPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETFStone(on root: SCNNode) {
        if root.childNode(withName: "htETFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPilotBearingPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETFSoil(on root: SCNNode) {
        if root.childNode(withName: "htETFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPilotBearingPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETFCloth(on root: SCNNode) {
        if root.childNode(withName: "htETFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPilotBearingPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETFBase(on root: SCNNode) {
        if root.childNode(withName: "htETFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPilotBearingPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETFShadow(on root: SCNNode) {
        if root.childNode(withName: "htETFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPilotBearingPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPilotBearingPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
