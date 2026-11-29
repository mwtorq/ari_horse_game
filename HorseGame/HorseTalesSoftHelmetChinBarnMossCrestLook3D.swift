import SceneKit
import UIKit

/// Soft HT SoftHelmetChinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetChinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICOBlooms(on: root)
        addICOStems(on: root)
        addICOLeaves(on: root)
        addICOBees(on: root)
        addICODew(on: root)
        addICOGrass(on: root)
        addICOButterfly(on: root)
        addICOStone(on: root)
        addICOSoil(on: root)
        addICOCloth(on: root)
        addICOBase(on: root)
        addICOShadow(on: root)
        polishSoftHelmetChinBarnMossCrestMaterials(on: root)
    }

    private static func addICOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetChinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICOStems(on root: SCNNode) {
        if root.childNode(withName: "htICOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetChinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetChinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICOBees(on root: SCNNode) {
        if root.childNode(withName: "htICOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetChinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICODew(on root: SCNNode) {
        if root.childNode(withName: "htICODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetChinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICOGrass(on root: SCNNode) {
        if root.childNode(withName: "htICOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetChinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetChinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICOStone(on root: SCNNode) {
        if root.childNode(withName: "htICOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetChinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICOSoil(on root: SCNNode) {
        if root.childNode(withName: "htICOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetChinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICOCloth(on root: SCNNode) {
        if root.childNode(withName: "htICOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetChinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICOBase(on root: SCNNode) {
        if root.childNode(withName: "htICOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetChinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICOShadow(on root: SCNNode) {
        if root.childNode(withName: "htICOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetChinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetChinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
