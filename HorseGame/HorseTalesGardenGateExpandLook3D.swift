import SceneKit
import UIKit

/// Soft HT GardenGateExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGardenGateExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addGatePosts(on: root)
        addGateDoor(on: root)
        addGateArch(on: root)
        addGateHinges(on: root)
        addGateLatch(on: root)
        addGateVines(on: root)
        addGateBlooms(on: root)
        addGateLantern(on: root)
        addGatePath(on: root)
        addGateSign(on: root)
        addGateBase(on: root)
        addGateShadow(on: root)
        polishGardenGateExpandMaterials(on: root)
    }

    private static func addGatePosts(on root: SCNNode) {
        if root.childNode(withName: "htGatePosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGatePosts"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let post = GeometryKit3D.gardenGateExpandPost(index: i)
            post.position = SCNVector3(p.x + Float(i) * 1.2 - 0.6, 0.8, p.z + 1.0)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addGateDoor(on root: SCNNode) {
        if root.childNode(withName: "htGateDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateDoor"
        let p = WorldCoords3D.place(.frankGarden)
        let d = GeometryKit3D.gardenGateExpandDoor()
        d.position = SCNVector3(p.x, 0.65, p.z + 1.0)
        d.eulerAngles.y = -0.3
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addGateArch(on root: SCNNode) {
        if root.childNode(withName: "htGateArch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateArch"
        let p = WorldCoords3D.place(.frankGarden)
        let a = GeometryKit3D.gardenGateExpandArch()
        a.position = SCNVector3(p.x, 1.55, p.z + 1.0)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addGateHinges(on root: SCNNode) {
        if root.childNode(withName: "htGateHinges", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateHinges"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let h = GeometryKit3D.gardenGateExpandHinge(index: i)
            h.position = SCNVector3(p.x - 0.55, 0.4 + Float(i) * 0.6, p.z + 1.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addGateLatch(on root: SCNNode) {
        if root.childNode(withName: "htGateLatch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateLatch"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.gardenGateExpandLatch()
        l.position = SCNVector3(p.x + 0.45, 0.7, p.z + 1.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addGateVines(on root: SCNNode) {
        if root.childNode(withName: "htGateVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateVines"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let v = GeometryKit3D.gardenGateExpandVine(index: i)
            v.position = SCNVector3(p.x - 0.5 + Float(i) * 0.3, 1.2, p.z + 1.05)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addGateBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGateBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let f = GeometryKit3D.gardenGateExpandBloom(index: i)
            f.position = SCNVector3(p.x - 0.4 + Float(i) * 0.2, 1.4, p.z + 1.1)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addGateLantern(on root: SCNNode) {
        if root.childNode(withName: "htGateLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateLantern"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.gardenGateExpandLantern()
        l.position = SCNVector3(p.x + 0.6, 1.3, p.z + 1.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addGatePath(on root: SCNNode) {
        if root.childNode(withName: "htGatePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGatePath"
        let p = WorldCoords3D.place(.frankGarden)
        let path = GeometryKit3D.gardenGateExpandPath()
        path.position = SCNVector3(p.x, 0.02, p.z + 0.2)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addGateSign(on root: SCNNode) {
        if root.childNode(withName: "htGateSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateSign"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.gardenGateExpandSign()
        s.position = SCNVector3(p.x, 1.7, p.z + 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addGateBase(on root: SCNNode) {
        if root.childNode(withName: "htGateBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.gardenGateExpandBase()
        b.position = SCNVector3(p.x, 0.01, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addGateShadow(on root: SCNNode) {
        if root.childNode(withName: "htGateShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.gardenGateExpandShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishGardenGateExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
