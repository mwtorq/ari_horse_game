import SceneKit
import UIKit

/// Soft HT SoftBarnFirstAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFirstAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPOBlooms(on: root)
        addGPOStems(on: root)
        addGPOLeaves(on: root)
        addGPOBees(on: root)
        addGPODew(on: root)
        addGPOGrass(on: root)
        addGPOButterfly(on: root)
        addGPOStone(on: root)
        addGPOSoil(on: root)
        addGPOCloth(on: root)
        addGPOBase(on: root)
        addGPOShadow(on: root)
        polishSoftBarnFirstAidMossCrestMaterials(on: root)
    }

    private static func addGPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFirstAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPOStems(on root: SCNNode) {
        if root.childNode(withName: "htGPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFirstAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFirstAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPOBees(on root: SCNNode) {
        if root.childNode(withName: "htGPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFirstAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPODew(on root: SCNNode) {
        if root.childNode(withName: "htGPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFirstAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFirstAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFirstAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPOStone(on root: SCNNode) {
        if root.childNode(withName: "htGPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFirstAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFirstAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFirstAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPOBase(on root: SCNNode) {
        if root.childNode(withName: "htGPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFirstAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFirstAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFirstAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
