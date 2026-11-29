import SceneKit
import UIKit

/// Soft HT SoftHaltMarkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaltMarkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOSBlooms(on: root)
        addFOSStems(on: root)
        addFOSLeaves(on: root)
        addFOSBees(on: root)
        addFOSDew(on: root)
        addFOSGrass(on: root)
        addFOSButterfly(on: root)
        addFOSStone(on: root)
        addFOSSoil(on: root)
        addFOSCloth(on: root)
        addFOSBase(on: root)
        addFOSShadow(on: root)
        polishSoftHaltMarkerBarnMossCrestMaterials(on: root)
    }

    private static func addFOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaltMarkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOSStems(on root: SCNNode) {
        if root.childNode(withName: "htFOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaltMarkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaltMarkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOSBees(on root: SCNNode) {
        if root.childNode(withName: "htFOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaltMarkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOSDew(on root: SCNNode) {
        if root.childNode(withName: "htFOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaltMarkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaltMarkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaltMarkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOSStone(on root: SCNNode) {
        if root.childNode(withName: "htFOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaltMarkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHaltMarkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHaltMarkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOSBase(on root: SCNNode) {
        if root.childNode(withName: "htFOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHaltMarkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHaltMarkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaltMarkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
