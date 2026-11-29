import SceneKit
import UIKit

/// Soft HT SoftHubCapPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHubCapPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECSBlooms(on: root)
        addECSStems(on: root)
        addECSLeaves(on: root)
        addECSBees(on: root)
        addECSDew(on: root)
        addECSGrass(on: root)
        addECSButterfly(on: root)
        addECSStone(on: root)
        addECSSoil(on: root)
        addECSCloth(on: root)
        addECSBase(on: root)
        addECSShadow(on: root)
        polishSoftHubCapPullerMossCrestMaterials(on: root)
    }

    private static func addECSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHubCapPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECSStems(on root: SCNNode) {
        if root.childNode(withName: "htECSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHubCapPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHubCapPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECSBees(on root: SCNNode) {
        if root.childNode(withName: "htECSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHubCapPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECSDew(on root: SCNNode) {
        if root.childNode(withName: "htECSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHubCapPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECSGrass(on root: SCNNode) {
        if root.childNode(withName: "htECSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHubCapPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHubCapPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECSStone(on root: SCNNode) {
        if root.childNode(withName: "htECSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHubCapPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECSSoil(on root: SCNNode) {
        if root.childNode(withName: "htECSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECSCloth(on root: SCNNode) {
        if root.childNode(withName: "htECSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECSBase(on root: SCNNode) {
        if root.childNode(withName: "htECSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECSShadow(on root: SCNNode) {
        if root.childNode(withName: "htECSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHubCapPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
