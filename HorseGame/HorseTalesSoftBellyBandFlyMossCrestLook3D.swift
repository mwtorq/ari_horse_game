import SceneKit
import UIKit

/// Soft HT SoftBellyBandFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellyBandFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGSBlooms(on: root)
        addFGSStems(on: root)
        addFGSLeaves(on: root)
        addFGSBees(on: root)
        addFGSDew(on: root)
        addFGSGrass(on: root)
        addFGSButterfly(on: root)
        addFGSStone(on: root)
        addFGSSoil(on: root)
        addFGSCloth(on: root)
        addFGSBase(on: root)
        addFGSShadow(on: root)
        polishSoftBellyBandFlyMossCrestMaterials(on: root)
    }

    private static func addFGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellyBandFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGSStems(on root: SCNNode) {
        if root.childNode(withName: "htFGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellyBandFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellyBandFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGSBees(on root: SCNNode) {
        if root.childNode(withName: "htFGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellyBandFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGSDew(on root: SCNNode) {
        if root.childNode(withName: "htFGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellyBandFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellyBandFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellyBandFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGSStone(on root: SCNNode) {
        if root.childNode(withName: "htFGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellyBandFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBellyBandFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBellyBandFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGSBase(on root: SCNNode) {
        if root.childNode(withName: "htFGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBellyBandFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBellyBandFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellyBandFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
